-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32615065, "Shura the Combat Star", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Fusion Summoned card you control is destroyed by an opponent's card and sent to your GY: You can Special Summon 1 \"Idaten the Conqueror Star\" from your Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "idaten the conqueror star" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
