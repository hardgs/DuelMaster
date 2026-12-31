-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16227633, "Mementotlan Bone Back", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a face-up \"Memento\" monster(s) you control leaves the field because of an opponent's card: Special Summon 1 \"Mementoal Tecuhtlica - Combined Creation\" from your hand or Deck, ignoring its Summoning conditions. If your opponent moves a \"Memento\" monster(s) out of your GY, while this card is in you",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "memento" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
