import React, { useEffect, useMemo, useState } from "react"
import { createRoot } from "react-dom/client"

const BASE_CHARGE = 20
const HOURLY_RATES = {
  dog: 10,
  cat: 5,
  pig: 20
}

function formatDollars(value) {
  return new Intl.NumberFormat("en-US", { style: "currency", currency: "USD" }).format(value)
}

function BookingPricingWidget() {
  const [animalType, setAnimalType] = useState("")
  const [hoursRequested, setHoursRequested] = useState(0)

  useEffect(() => {
    const animalTypeField = document.getElementById("booking_animal_type")
    const hoursField = document.getElementById("booking_hours_requested")
    if (!animalTypeField || !hoursField) return undefined

    const syncState = () => {
      setAnimalType(animalTypeField.value)
      setHoursRequested(Number(hoursField.value) || 0)
    }

    syncState()
    animalTypeField.addEventListener("change", syncState)
    hoursField.addEventListener("input", syncState)

    return () => {
      animalTypeField.removeEventListener("change", syncState)
      hoursField.removeEventListener("input", syncState)
    }
  }, [])

  const estimatedTotal = useMemo(() => {
    const hourlyRate = HOURLY_RATES[animalType]
    if (!hourlyRate || hoursRequested < 2 || hoursRequested > 8) return null

    return BASE_CHARGE + (hourlyRate * hoursRequested)
  }, [animalType, hoursRequested])

  return React.createElement(
    "aside",
    { className: "rounded-lg border border-slate-200 bg-white p-4 text-sm text-slate-700" },
    React.createElement("h2", { className: "text-base font-semibold text-slate-900" }, "Pricing Preview"),
    React.createElement(
      "p",
      { className: "mt-1 text-slate-600" },
      "Base charge: ",
      React.createElement("strong", null, formatDollars(BASE_CHARGE))
    ),
    React.createElement(
      "ul",
      { className: "mt-3 space-y-1 text-slate-600" },
      React.createElement("li", null, "Dog: ", React.createElement("strong", null, formatDollars(HOURLY_RATES.dog)), "/hour"),
      React.createElement("li", null, "Cat: ", React.createElement("strong", null, formatDollars(HOURLY_RATES.cat)), "/hour"),
      React.createElement("li", null, "Pig: ", React.createElement("strong", null, formatDollars(HOURLY_RATES.pig)), "/hour")
    ),
    React.createElement(
      "p",
      { className: "mt-4 rounded bg-slate-50 p-2 font-medium text-slate-800" },
      estimatedTotal ? `Estimated total: ${formatDollars(estimatedTotal)}` : "Estimated total: Select animal type and 2-8 hours."
    )
  )
}

function mountBookingPricingWidget() {
  const container = document.getElementById("booking-pricing-widget")
  if (!container) return

  if (container.dataset.reactMounted === "true") return
  container.dataset.reactMounted = "true"

  createRoot(container).render(React.createElement(BookingPricingWidget))
}

document.addEventListener("turbo:load", mountBookingPricingWidget)
