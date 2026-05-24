def sol(arr,k):
    n=len(arr) 
    
    arr=[0]+arr
    
    p=[0]*(n+1)
    
    d={0:0}
    
    ans=0
    
    for i in range(1,n+1):
        
        p[i]=p[i-1]+arr[i]
        
    for i in range(1,n+1):
        
        x=p[i]-k
        
        if x in d:
            
            ans=max(ans,i-d[x])
            
        else:
        
            d[p[i]]=i
        
    return ans if ans != float('inf') else -1
    
A = [10,5,2,7,1,9,8,7]   

k = 15

m=sol(A,k)

i=0

j=0

n=len(A)

s=0

c=0

while j<n:
    
    s=s+A[j]
    
    
    if j-i+1<m:
        
        pass
        
        
        
    elif (j-i+1)==m:
        
        if s==k:
            
            c=c+1
            
        s=s-A[i]
        
        i=i+1
        
    j+=1    
        
       
        
    
print(c)




        

    
