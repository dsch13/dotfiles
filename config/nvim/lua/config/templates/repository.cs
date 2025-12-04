namespace {{ namespace }};

public class {{ class_name }} : IRepository<T>
{
    public T ReturnValue { get; set; } = new T();

    public async Task<T> LoadAllAsync()
    {
        ReturnValue = await LoadAsync();
        return ReturnValue;
    }

    public async Task<T> LoadAsync()
    {
        T retVal = new T();

        StringBuilder cmdStringBuilder = new StringBuilder();

        using NpgsqlConnection connection = new(DatabaseHelper.ConnectionString);
        await connection.OpenAsync();

        using NpgsqlCommand command = new(cmdStringBuilder.ToString(), connection);

        command.CommandText = cmdStringBuilder.ToString();
        NpgsqlDataReader sdr = await command.ExecuteReaderAsync();

        while (await sdr.ReadAsync())
        {
            retVal = T.Get(sdr);
        }

        await sdr.CloseAsync();
        await sdr.DisposeAsync();

        return retVal;
    }
}
