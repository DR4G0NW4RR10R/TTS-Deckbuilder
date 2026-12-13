MASTER_DECK_GUID = "c82871"

function onload()
    masterDeck = getObjectFromGUID(MASTER_DECK_GUID)
end

function buildDeck(cardList)
    masterDeck = getObjectFromGUID(MASTER_DECK_GUID)
     
    for index, target in ipairs(cardList) do -- iterate through user-provided list
        found = false -- keeps track of if the card was found
        for index, card in ipairs(masterDeck.getObjects()) do -- search the master deck
            if target == card.name then
                -- mark card as found, remove card from master deck, clone card into new deck, clone card into master deck, delete card
                found = true
                originalCard = masterDeck.takeObject({guid = card.guid})
                clonedCard = originalCard.clone()
                masterDeck.putObject(originalCard)
                originalCard.destruct()
                --log("Cloned card " .. card.name) -- optionally, uncomment this line to also log found cards
            end
        end
        if not found then -- flag cards not found
            log("Card not found: " .. target)
        end
    end
end

function saveDeck(deckGuid) --saves card list to notes section
    deckToSave = getObjectFromGUID(deckGuid)
    deckList = ""
    for index, card in ipairs(deckToSave.getObjects()) do
        deckList = deckList .. card.name .. "\n"
    end
    Notes.setNotes(deckList)
end

function onChat(message, sender)
    if message == "!buildDeck" then 
        listText = Notes.getNotes()
        cardList = mysplit(listText, "\n")
        buildDeck(cardList)
    end
    if message == "!saveDeck" then
        targetGuid = Notes.getNotes()
        saveDeck(targetGuid)
    end
end

-- Source - https://stackoverflow.com/a/7615129
-- Posted by user973713, modified by community. See post 'Timeline' for change history
-- Retrieved 2026-12-12, License - CC BY-SA 4.0

function mysplit(inputstr, sep)
  if sep == nil then
    sep = "%s"
  end
  local t = {}
  for str in string.gmatch(inputstr, "([^"..sep.."]+)") do
    table.insert(t, str)
  end
  return t
end
