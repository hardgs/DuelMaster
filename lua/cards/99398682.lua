-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99398682, "Crimson Call", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 Level 4 or lower Fiend monster from your GY to your hand, or if you control \"Red Dragon Archfiend\" or a Synchro Monster that mentions it, you can add 1 such monster from your Deck instead. At the end of the Damage Step, if your \"/Assault Mode\" monster or \"Red Dragon Archfiend\" attacked: You ca",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
    end,
  }
end)
