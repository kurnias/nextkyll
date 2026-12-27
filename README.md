# nextkyll

Welcome to your new Jekyll theme! In this directory, you'll find the files you need to be able to package up your theme into a gem. Put your layouts in `_layouts`, your includes in `_includes`, your sass files in `_sass` and any other assets in `assets`.

To experiment with this code, add some sample content and run `bundle exec jekyll serve` – this directory is setup just like a Jekyll site!

TODO: Delete this and the text above, and describe your gem


## Installation

Add this line to your Jekyll site's `Gemfile`:

```ruby
gem "nextkyll"
```

And add this line to your Jekyll site's `_config.yml`:

```yaml
theme: nextkyll
```

And then execute:

    $ bundle

Or install it yourself as:

    $ gem install nextkyll

## Usage

TODO: Write usage instructions here. Describe your available layouts, includes, sass and/or assets.

### Photo gallery

The `photos` layout shows every image in a folder as a "bento" grid: 3 columns
on wide screens, 2 on narrow ones, with each photo in a tile close to its shape.
The grid is laid out at build time so it packs without holes.

1. Enable the theme plugin in `_config.yml`:

   ```yaml
   plugins:
     - nextkyll
   ```

2. Create a page, for example `photos.md`:

   ```yaml
   ---
   layout: photos
   title: Photos
   permalink: /photos/
   ---
   ```

3. Put JPEG, PNG, WebP, AVIF or GIF files in `assets/images/photos/`. Photos are
   ordered by file name, and their alt text is the file name. A file name that
   starts with `hlp_` (highlight) gets a large tile; the prefix is left out of
   the alt text.

Optional settings in `_config.yml`:

```yaml
photos:
  dir: /assets/images/photos/ # folder of the photos; a page can set photos_dir instead
  seed: summer                # any text; changes the arrangement
```

The plugin is pure Ruby with no extra gems. GitHub Pages builds with plugins
only when the site is built by a GitHub Actions workflow; the classic Pages
builder ignores the plugin. Without the plugin the layout still works and shows
every photo as a plain square tile.

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/[USERNAME]/hello. This project is intended to be a safe, welcoming space for collaboration, and contributors are expected to adhere to the [Contributor Covenant](http://contributor-covenant.org) code of conduct.

## Development

To set up your environment to develop this theme, run `bundle install`.

Your theme is setup just like a normal Jekyll site! To test your theme, run `bundle exec jekyll serve` and open your browser at `http://localhost:4000`. This starts a Jekyll server using your theme. Add pages, documents, data, etc. like normal to test your theme's contents. As you make modifications to your theme and to your content, your site will regenerate and you should see the changes in the browser after a refresh, just like normal.

When your theme is released, only the files in `_layouts`, `_includes`, `_sass` and `assets` tracked with Git will be bundled.
To add a custom directory to your theme-gem, please edit the regexp in `nextkyll.gemspec` accordingly.

## License

The theme is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).

