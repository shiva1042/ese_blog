import { useEffect } from 'react'

export default function useDocumentTitle(title) {
  useEffect(() => {
    const prev = document.title
    document.title = title ? `${title} | ESE ECE Blog` : 'ESE ECE Blog — Electronics & Telecom Knowledge Base'
    return () => { document.title = prev }
  }, [title])
}
