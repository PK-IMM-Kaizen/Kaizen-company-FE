export default defineEventHandler((event) => {
    return {
        status: 'success',
        message: 'Nitro Server Boundary is running!',
        timestamp: new Date().toISOString(),
        project: 'Kaizen Company V1'
    }
})
