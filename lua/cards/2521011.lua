-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2521011, "Brotherhood of the Fire Fist - Swallow", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Special Summon this card (from your hand) by sending 3 face-up \"Fire Formation\" Spell/Trap Cards you control to the Graveyard.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Normal or Special Summoned: You can Set 1 \"Fire Formation\" Trap Card directly from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fire formation" }, kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Face-up Beast-Warrior-Type monsters you control cannot be targeted by your opponent's card effects.",
    props = { "cannot_be_targeted" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Beast-Warrior", kind = "monster", faceUp = true }, t, g) end,
  }
end)
