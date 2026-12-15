FROM ruby:3.3-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    git \
    libyaml-dev \
    pkg-config \
    zlib1g-dev \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY Gemfile ./
RUN bundle install

EXPOSE 4000 35729

CMD ["sh", "-c", "bundle check || bundle install && bundle exec jekyll serve --host 0.0.0.0 --port 4000 --livereload --force_polling"]
