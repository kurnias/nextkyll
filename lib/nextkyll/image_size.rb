# frozen_string_literal: true

module Nextkyll
  # Width and height of a local image as it is displayed (JPEG EXIF orientation
  # applied), or nil if the size cannot be read. Pure Ruby, no gems: reads only
  # the headers of JPEG, PNG, GIF and WebP files. Results are cached per path and
  # mtime for the duration of the build.
  module ImageSize
    CACHE = {}

    module_function

    def read(path)
      key = [path, File.mtime(path).to_i]
      return CACHE[key] if CACHE.key?(key)

      CACHE[key] = File.open(path, "rb") { |f| detect(f) }
    rescue StandardError
      nil
    end

    def detect(f)
      head = f.read(32) || ""
      f.rewind
      if head.start_with?("\xFF\xD8".b)
        jpeg(f)
      elsif head.start_with?("\x89PNG".b)
        head[16, 8].unpack("NN")
      elsif head.start_with?("GIF8")
        head[6, 4].unpack("vv")
      elsif head[0, 4] == "RIFF" && head[8, 4] == "WEBP"
        webp(f)
      end
    end

    def jpeg(f)
      f.seek(2)
      orientation = 1
      loop do
        marker = f.read(2)
        return nil unless marker && marker.getbyte(0) == 0xFF

        type = marker.getbyte(1)
        next f.seek(-1, IO::SEEK_CUR) if type == 0xFF # fill byte
        next if type.between?(0xD0, 0xD9) || type == 0x01 # markers without length

        len = f.read(2).unpack1("n")
        if type == 0xE1
          orientation = exif_orientation(f.read(len - 2)) || orientation
        elsif (0xC0..0xCF).cover?(type) && ![0xC4, 0xC8, 0xCC].include?(type)
          h, w = f.read(5).unpack("xnn")
          return orientation.between?(5, 8) ? [h, w] : [w, h]
        else
          f.seek(len - 2, IO::SEEK_CUR)
        end
      end
    end

    def exif_orientation(data)
      return nil unless data&.start_with?("Exif\0\0".b)

      tiff = data[6..]
      fmt = tiff[0, 2] == "II" ? "v" : "n"
      long = fmt == "v" ? "V" : "N"
      ifd = tiff[4, 4].unpack1(long)
      count = tiff[ifd, 2].unpack1(fmt)
      count.times do |i|
        entry = tiff[ifd + 2 + i * 12, 12]
        return entry[8, 2].unpack1(fmt) if entry && entry[0, 2].unpack1(fmt) == 0x0112
      end
      nil
    rescue StandardError
      nil
    end

    def webp(f)
      f.seek(12)
      chunk = f.read(4)
      data = f.read(26) || ""
      case chunk
      when "VP8X"
        w = data[8, 3].unpack("C3").each_with_index.sum { |b, i| b << (8 * i) } + 1
        h = data[11, 3].unpack("C3").each_with_index.sum { |b, i| b << (8 * i) } + 1
        [w, h]
      when "VP8 "
        w, h = data[10, 4].unpack("vv")
        [w & 0x3FFF, h & 0x3FFF]
      when "VP8L"
        bits = data[5, 4].unpack1("V")
        [(bits & 0x3FFF) + 1, ((bits >> 14) & 0x3FFF) + 1]
      end
    end
  end
end
