FROM ruby:3.3

WORKDIR /srv/jekyll

# Install dependencies first so this layer is cached until the Gemfile changes.
COPY Gemfile Gemfile.lock* ./
RUN bundle install

EXPOSE 4000 35729

CMD ["bundle", "exec", "jekyll", "serve", "--livereload", "--host", "0.0.0.0", "--drafts", "--force_polling"]
