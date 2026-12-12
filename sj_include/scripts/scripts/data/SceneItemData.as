package data
{
   public class SceneItemData extends RoleData implements IDisplayData
   {
      
      private var m_gid:int;
      
      public var res_id:int;
      
      public var actId:int;
      
      public var damageActId:int;
      
      public var showHP:int;
      
      public var showRuin:int;
      
      public var isObstacle:int;
      
      public var obstacleW:int;
      
      public var obstacleH:int;
      
      public function SceneItemData()
      {
         super();
      }
      
      override public function get id() : int
      {
         return this.m_gid;
      }
      
      override public function set id(param1:int) : void
      {
         this.m_gid = param1;
      }
   }
}

