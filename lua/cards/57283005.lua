-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57283005, "Harpie & Amazoness Rakshasa Formation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Harpie\" or \"Amazoness\" monster in your GY or banishment; Special Summon it, then you can apply 1 of these effects based on the number of \"Amazoness\" monsters and \"Harpie Lady\" you control.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { names = { "harpie", "amazoness" }, kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "1+: Place 1 \"Eyelluring Mirror Wall\" from your Deck face-up in your Spell & Trap", "2+: Take control of 1 monster your opponent controls.", "3+: Destroy all monsters your opponent controls." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, who = "me" })
      end
      if opt == 3 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
