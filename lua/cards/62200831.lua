-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62200831, "Gunkan Sushipyard Seaside Supper Spot", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you Normal or Special Summon a \"Gunkan\" monster(s), even during the Damage Step: You can place 1 \"Gunkan\" card from your Deck on top of your Deck.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 \"Gunkan Suship Shari\" from your hand, then Special Summon 1 \"Gu" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "gunkan suship shari" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "gunkan" }, kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
