-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62742651, "Armored Axon Kicker", function(c)
  c:ignition{
    range = { "grave" },
    description = "Then, you can Special Summon 1 monster from your Graveyard with ATK less than or equal to the damage you took.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
