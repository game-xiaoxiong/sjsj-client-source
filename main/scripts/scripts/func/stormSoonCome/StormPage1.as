package func.stormSoonCome
{
   import flash.display.MovieClip;
   
   public class StormPage1
   {
      
      private var m_content:MovieClip;
      
      private var m_taskList:Vector.<TaskItem>;
      
      private var m_bg:MovieClip;
      
      public function StormPage1(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function init() : void
      {
         var _loc1_:int = 0;
         m_taskList = new Vector.<TaskItem>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_taskList.push(new TaskItem(m_content["fla_mcTask" + _loc1_],_loc1_));
            _loc1_++;
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_taskList[_loc1_].update();
            _loc1_++;
         }
      }
   }
}

