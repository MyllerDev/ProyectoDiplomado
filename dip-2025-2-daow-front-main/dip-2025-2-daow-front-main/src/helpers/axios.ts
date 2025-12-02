import axios from 'axios'

export const instanceAxios = axios.create({
  baseURL: 'http://127.0.0.1:8000/api/v1',
  timeout: 1000,
  headers: { 'Content-Type': 'application/json' },
})

instanceAxios.interceptors.request.use(
  function (config) {
    const tokenJWT = localStorage.getItem('access_token')
    if (tokenJWT != null || tokenJWT != undefined) {
      config.headers.Authorization = 'Bearer ' + tokenJWT
    }
    return config
  },
  function (error) {
    return Promise.reject(error)
  },
)
