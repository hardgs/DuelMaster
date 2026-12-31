-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46939151, "Earthbound Prisoner Ground Keeper", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can Special Summon 1 Level 5 or lower \"Earthbound\" monster from your Deck or GY, except \"Earthbound Prisoner Ground Keeper\", also you cannot Special Summon from the Extra Deck for the rest of this turn, except Fusion or Synchro Monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "earthbound" }, kind = "monster", levelMax = 5 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "\"Earthbound\" monsters you control cannot be destroyed by battle or card effects while there is a card in a Field Zone.",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
end)
