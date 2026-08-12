import { serverSupabaseClient } from '#supabase/server'

export default defineEventHandler(async (event) => {
    const client = await serverSupabaseClient(event)

    const { data, error } = await client
        .from('organization_profiles')
        .select('*')

    if (error) {
        throw createError({
            statusCode: 500,
            statusMessage: error.message
        })
    }

    return {
        status: 'success',
        data
    }
})

