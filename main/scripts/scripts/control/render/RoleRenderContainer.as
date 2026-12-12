package control.render
{
   public class RoleRenderContainer extends AbsRenderContainer
   {
      
      private var m_roleId:int;
      
      public function RoleRenderContainer(param1:int)
      {
         super();
         m_roleId = param1;
      }
      
      public function get key() : int
      {
         return m_roleId;
      }
   }
}

