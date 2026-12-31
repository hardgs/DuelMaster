-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81615450, "Reptilianne Ramifications", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send 1 card from your hand to the GY and activate 2 of these effects, in sequence; \u{25cf} Add 1 \"Reptilianne\" monster from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 \"Reptilianne\" Spell/Trap from your Deck to your hand, except \"Reptilianne ", "Change the ATK of 1 monster your opponent controls to 0." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "reptilianne" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
