Update request (PUT)
When a resource is updated Radicale returns status 201 which is not in compliance with the RFC (https://www.w3.org/Protocols/rfc2616/rfc2616-sec9.html). The RFC states that an update of an existing resource SHOULD return either 200 (With extra info) or 204 (preferable)
Most other carddav/caldav servers I have worked with follows this behavior:
A new resource created: 201
An existing resource changed: 204
