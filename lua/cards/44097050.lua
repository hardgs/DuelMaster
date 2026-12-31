-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44097050, "Mecha Phantom Beast Auroradon", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    description = "If this card is Link Summoned: You can activate this effect; Special Summon 3 \"Mecha Phantom Beast Tokens\" (Machine/WIND/Level 3/ATK 0/DEF 0), also you cannot Link Summon for the rest of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "token", count = 3, name = "Mecha Phantom Beast Tokens", atk = 0, def = 0, level = 3, attribute = "WIND" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Tribute up to 3 monsters, then apply 1 of these effects, based on the number Tributed; \u{25cf} 1: Destroy 1 card on the field.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "2: Special Summon 1 \"Mecha Phantom Beast\" monster from your Deck.", "3: Add 1 Trap from your GY to your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mecha phantom beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { kind = "trap" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
