-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1688285, "Traptrix Pinguicula", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can detach 1 material from this card; add 1 \"Traptrix\" monster from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "traptrix" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
