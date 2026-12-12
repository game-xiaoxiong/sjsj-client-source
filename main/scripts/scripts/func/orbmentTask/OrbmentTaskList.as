package func.orbmentTask
{
   import flash.display.MovieClip;
   
   public class OrbmentTaskList
   {
      
      private var m_content:MovieClip;
      
      private var m_taskVec:Vector.<OrbmentTaskCountryItem>;
      
      public function OrbmentTaskList(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_taskVec = new Vector.<OrbmentTaskCountryItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_taskVec.push(new OrbmentTaskCountryItem(m_content["fla_mcTask" + (_loc1_ + 1)],_loc1_ + 1));
            _loc1_++;
         }
      }
      
      public function refresh() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_taskVec[_loc1_].refresh();
            _loc1_++;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

