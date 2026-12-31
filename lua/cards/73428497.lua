-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73428497, "Geargiarsenal", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 200 ATK for each \"Geargia\" monster you control.",
    stat = { atk = function(g, t) return 200 * #kit.candidates({ t = "cards", who = "me", where = "monster", filter = { names = { "geargia" }, kind = "monster" } }, g) end },
  }
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card; Special Summon 1 \"Geargia\" monster from your Deck in Defense Position, except \"Geargiarsenal\".",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "geargia" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
