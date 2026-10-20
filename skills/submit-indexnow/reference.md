# IndexNow protocol (Bing)

IndexNow in Bing Webmaster tools guide.

## Host your API key

Option 1: Host your UTF-8 key file at the root of your website: https://www.example.com/<your-key>.txt This file must contain the key <your-key>

Option 2: Host one to many UTF-8 encoded text key files in other locations within the same host.

Note: If you submit a URL, you must specify the key file location as keyLocation URLs parameter value: https://<searchengine>/indexnow?url=http://www.example.com/product.html&key=<your-key>&keyLocation=http://www.example.com/myIndexNowKey63638.txt

## Submit URLs

Submit individual or bulk URLs with your key location as your URL parameter: Send one URL via an HTTP request

Submitting a set of URL via an HTTP request

Request

```
POST /IndexNow HTTP/1.1
Content-Type: application/json; charset=utf-8
Host: api.indexnow.org
{
  "host": "www.example.org",
  "key": "<your-key>",
  "keyLocation": "https://www.example.org/<your-key>.txt",
  "urlList": [
      "https://www.example.org/url1",
      "https://www.example.org/folder/url2",
      "https://www.example.org/url3"
      ]
}
```

Response

| HTTP Code | Response             | Reasons                                                                                        |
| --------- | -------------------- | ---------------------------------------------------------------------------------------------- |
| 200       | Ok                   | URL submitted successfully                                                                     |
| 400       | Bad request          | Invalid format                                                                                 |
| 403       | Forbidden            | In case of key not valid (e.g. key not found, file found but key not in the file)              |
| 422       | Unprocessable Entity | In case of URLs don’t belong to the host or the key is not matching the schema in the protocol |
| 429       | Too Many Requests    | Too Many Requests (potential Spam)                                                             |

## Verify URLs

Use Bing Webmaster Tools to verify if your URLs are received by search engines.
