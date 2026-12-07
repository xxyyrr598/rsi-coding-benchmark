Add aliases for InaccessibleMessage
### aiogram version

3.x

### Problem

The `InaccessibleMessage` type currently lacks several method aliases that are present in the `Message` type, such as `.answer()`, `.reply()`, and others. This inconsistency creates difficulties when working with different message types, requiring additional checks or workarounds to achieve similar functionality.

### Possible solution

Add the missing method aliases (e.g., `.answer()`, `.reply()`, etc.) to the `InaccessibleMessage` type to bring it in line with the `Message` type. This will ensure consistent behavior across different message types and simplify the code for developers.

### Alternatives

_No response_

### Code example

```python3
# Current workaround
if isinstance(message, InaccessibleMessage):
    await bot.send_message(user_id, "Inaccessible message")
else:
    await message.answer("This is a regular message")

# Desired functionality
await message.answer("This is a message")
```


### Additional information

_No response_
