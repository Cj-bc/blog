// Local "mdi" pack for astro-icon, so that builds don't fetch icons from api.astroicon.dev.
// To use another icon, add its SVG to ./mdi/
const icons = import.meta.glob('./mdi/*.svg', { as: 'raw', eager: true })

export default (name: string) => {
    const svg = icons[`./mdi/${name}.svg`]
    if (!svg) throw new Error(`Icon "mdi:${name}" not found. Add src/icons/mdi/${name}.svg`)
    return svg
}
