-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47095439, "Zenet-Nakhte Sphinx", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by your opponent's activated effects, while equipped with an Equip Card.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "hand" },
    description = "You can discard this card; add 1 \"Zenet\" card from your Deck to your hand, except \"Zenet-Nakhte Sphinx\".",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "zenet" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    description = "You can send 1 face-up Normal Monster Card you control to the GY; change as many monsters your opponent controls as possible to face-down Defense Position, then you can Special Summon 1 Normal Monster from your GY.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { kind = "monster", isNormal = true, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "facedown" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
