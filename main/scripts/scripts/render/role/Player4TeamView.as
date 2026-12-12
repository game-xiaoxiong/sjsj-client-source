package render.role
{
   import control.IRenderControl;
   import control.load.IBitmapDataHolder;
   import data.IActionDataHolder;
   
   public class Player4TeamView extends Player
   {
      
      private var m_talk:PKTalk;
      
      public function Player4TeamView(param1:IBitmapDataHolder, param2:IActionDataHolder, param3:IRenderControl)
      {
         super(param1,param2,param3);
         select = false;
      }
      
      override protected function isShowPlayer() : Boolean
      {
         return true;
      }
      
      override protected function renderShadow(param1:int, param2:Boolean = true) : void
      {
      }
      
      public function talk(param1:String, param2:int = 0) : void
      {
         if(!m_talk)
         {
            m_talk = new PKTalk();
            m_talk.type = param2;
            addChild(m_talk);
         }
         m_talk.text = param1;
         if(param1 == "")
         {
            m_talk.visible = false;
         }
         else
         {
            m_talk.visible = true;
         }
      }
      
      public function moveTalk(param1:int, param2:int) : void
      {
         m_talk.x = param1;
         m_talk.y = param2;
      }
   }
}

