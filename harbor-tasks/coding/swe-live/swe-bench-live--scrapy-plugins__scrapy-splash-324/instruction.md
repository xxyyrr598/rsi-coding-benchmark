Review url being optional for SplashRequest
As part of https://github.com/scrapy-plugins/scrapy-splash/pull/269, the `url` parameter to `SplashRequest` is no longer optional.

@elacuesta noticed that this is a backward-incompatible change. Moreover, the upcoming Scrapy 2.4 will make this change unnecessary (https://github.com/scrapy/scrapy/pull/4835).

We should consider reverting that part of https://github.com/scrapy-plugins/scrapy-splash/pull/269.
Update or set the required Scrapy version
I noticed https://github.com/scrapy-plugins/scrapy-splash/pull/269 did not touch any documentation-like file, but those changes affect to the range of supported Scrapy versions.

I think we need to cover (or update, if already covered) the range of supported Scrapy versions, and probably update `setup.py` file accordingly.
