// GENERATED from 71921856.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_target } from '../kit.js';

export default defineCard(71921856, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 100 ATK for each Xyz Material attached to it.",
    stat: {
      atk: (g, t) => {
        return (100 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            isXyz: true,
          },
        }, g)));
      },
    },
  });
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this card you control is destroyed by your opponent's card (by battle or card effect) and sent to your Graveyard: You can target Level 4 or lower \"Battlin' Boxer\" monsters in your Graveyard, up to the number of Xyz Materials this card had on the field; Special Summon those targets.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "both",
        filter: {
          names: ["battlin' boxer"],
          kind: "monster",
          levelMax: 4,
          isXyz: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Number 79: Battlin' Boxer Nova Kaiser" });
