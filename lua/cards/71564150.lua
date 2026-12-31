-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71564150, "Perditious Puppeteer", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 card; gain control of all face-up Level 3 or lower monsters your opponent controls, until the End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", levelMax = 3, faceUp = true }, n = { min = 1, max = 99, all = true } }, who = "me" })
    end,
  }
end)
