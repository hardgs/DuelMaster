-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81756619, "Succumbing-Song Morganite", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "For the rest of this Duel, apply the following effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "You cannot activate monster effects in the hand.", "Monsters you control can make up to 2 attacks on monsters during each Battle Pha", "If your monster battles an opponent's monster, any battle damage it inflicts to " }, "Choose an effect")
      if opt == 3 then
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "morganite" } }, n = { min = 1, max = 1 } }, reveal = true })
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "bottom" })
      end
    end,
  }
end)
