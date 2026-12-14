import { NextRequest } from 'next/server';
import { callPrivilegedRpc, isSameOrigin, noStoreHeaders } from '../identity/_lib';
import { workspaceSessionFromRequest } from '../workspace-session/_lib';
export const dynamic='force-dynamic';
export async function GET(request: NextRequest) {
  const headers=noStoreHeaders();
  const session=workspaceSessionFromRequest(request);
  if(!session || (request.headers.has('origin') && !isSameOrigin(request))) return Response.json({ok:false},{status:401,headers});
  try {
    const data=await callPrivilegedRpc<{ok:boolean}>('school_my_duty_display',{p_session_id:session.id,p_session_secret:session.secret},6000);
    return Response.json(data,{headers,status:data?.ok?200:401});
  } catch { return Response.json({ok:false},{headers,status:503}); }
}
