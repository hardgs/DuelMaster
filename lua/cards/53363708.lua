-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53363708, "Supermagic Sword of Raptinus", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "At the start of the Battle Phase: You can change the equipped monster's battle position, and if you do, immediately after this effect resolves, Normal Summon 1 monster. Apply this effect depending on the equipped monster's battle position.",
    condition = function(g) return (g.phase == "battle" or ("battle" == "main1" and g.phase == "main2")) and g.isMyTurn end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Attack Position: Your opponent cannot target the equipped monster with card effe", "Defense Position: The equipped monster cannot be destroyed by battle." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      end
    end,
  }
end)
