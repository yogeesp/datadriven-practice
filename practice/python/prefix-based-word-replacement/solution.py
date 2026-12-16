def prefix_based_word_replacement(roots: list[str], sentence: str):
    
    words = sentence.split()
    roots.sort(key=len)
    final = []
    for i,word in enumerate(words):
       for root in roots: 
            if word[:(len(root))] == root:
                words[i] = root
                break
    return ' '.join(words)
