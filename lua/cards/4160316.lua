-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4160316, "Centur-Ion Bonds", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Place 1 \"Centur-Ion\" monster from your hand or GY in your Spell & Trap Zone as a face-up Continuous Trap. If a \"Centur-Ion\" Synchro Monster(s) is Special Summoned to your field, while this card is in your GY (except during the Damage Step): You can banish this card, then target 1 \"Centur-Ion\" monste",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "centur-ion" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
