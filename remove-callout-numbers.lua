function Span (el)
    if el.classes:includes('chapter-number') then
      -- Hier könnte man prüfen, ob der Parent ein Callout ist
      return {} -- Entfernt das Element (die Nummer)
    end
  end
  