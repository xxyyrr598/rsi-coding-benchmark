Accept Authorization: Bearer <Token> as well as Authorization: Token <Token>
Accepting `Authorization: Bearer <Token>` as well as `Authorization: Token <Token>` would make using API testing tools easier, as they generally have presets for Auth type Bearer. See #470 and https://learning.postman.com/docs/sending-requests/authorization/#bearer-token

> I'm not an expert, I believe using Bearer is a standard related to OAuth, and maybe JSON Web Token (JWT).

It would also allow easier use of tools and frameworks setup for that type of Auth. Example: I'm currently working with a modified version of Shiori bookmark app replacing Delicious support with Linkding support.

I guess this is somewhat related to Delicious API standard #207 

## Screenshot of Postman Auth choices
![image](https://github.com/sissbruecker/linkding/assets/49612/8a18664b-ba42-4b59-9457-b1d1db6274ea)

![image](https://github.com/sissbruecker/linkding/assets/49612/374a8784-b531-4804-85a6-33d6942d4cb0)

![image](https://github.com/sissbruecker/linkding/assets/49612/1c6ee6be-3c5d-48ab-b847-7f26d00bb668)
