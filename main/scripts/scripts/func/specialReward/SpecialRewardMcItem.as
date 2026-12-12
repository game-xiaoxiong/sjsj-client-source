package func.specialReward
{
   import com.utils.DisplayUtil;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class SpecialRewardMcItem
   {
      
      private var m_content:MovieClip;
      
      private var m_id:int;
      
      public function SpecialRewardMcItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_id = param2;
         if(m_id > 1000)
         {
            m_content.mouseChildren = false;
            m_content.buttonMode = true;
            m_content.addEventListener("click",onClick);
         }
         else
         {
            m_content.mouseEnabled = false;
            m_content.mouseChildren = false;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(m_id > 1000)
         {
            SpecialRewardControl.getInstance().openSpecialRewardPanel(m_id - 1000);
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
         if(param1)
         {
            DisplayUtil.play(this.m_content);
         }
         else
         {
            DisplayUtil.stop(this.m_content);
         }
      }
      
      public function get visible() : Boolean
      {
         return this.m_content.visible;
      }
      
      public function setPosition(param1:Number, param2:Number) : void
      {
         this.m_content.x = param1;
         this.m_content.y = param2;
      }
   }
}

