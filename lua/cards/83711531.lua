-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83711531, "Red-Eyes Metal Claws Dragon", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can send 1 face-down card you control to the GY; Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { faceUp = false } }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is Normal or Special Summoned, and you have \"Max Metalmorph\" in your field or GY: You can add 1 \"Metalmorph\" Trap from your Deck or GY to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "metalmorph" }, kind = "trap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
