-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71101678, "Earthbound Servant Geo Grasha", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster(s) in your opponent's possession is destroyed by battle or card effect: You can destroy all cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this face-up card in its owner's control leaves the field because of an opponent's card: You can Special Summon 1 \"Earthbound\" monster from your Deck or Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "earthbound" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
