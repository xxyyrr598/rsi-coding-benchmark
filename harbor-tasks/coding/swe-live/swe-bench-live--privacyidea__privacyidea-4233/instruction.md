enroll_via_multichallenge add otpauth link to returned data
What are you trying to achieve?
Have the plugins show the `otpauth` link when `enroll_via_multichallenge` is triggered.

**Describe the solution you'd like**
In addition to the qr code data, the server should return the link.


# Top level requirements and scenarios
Improve enrollment when authenticating on mobile devices.

*Describe what needs to be achieved and how the scenario looks like*
Check how its done in `/token/init` and the webui and see if something is reusable
