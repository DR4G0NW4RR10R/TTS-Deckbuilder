- Right-Click > Scripting > GUID to copy a deck's GUID
- Paste a GUID into the Notes section (bottom-right of the screen)
- Send `!saveDeck` in chat to save a list of card names to the Notes section
- Paste a list of cards into the notes section, one card per line. For duplicates, list a card multiple times
- Send `!buildDeck` in chat to load cards into the game. It looks for cards by the same name.
- Check the console to see if any cards were not found

Since the script gets cards by their name, pushing a new master deck and updating the GUID (see below) will make it so that players will play with the updated card when they build a deck. This also allows it to work with any TTS game and also automatically include new cards

For developers:
- This goes into the Global lua script
- Set the `MASTER_DECK_GUID` constant to the GUID of the master deck
- The buildDeck function grabs the object from that GUID and treats it like a deck. It grabs cards from there, so if a card does not exist in the provided master deck, that card will be skipped

No AI was used in the creation of this project
