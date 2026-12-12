package func.explore.ui
{
   import flash.display.MovieClip;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.explore.data.ClueItemData;
   import utils.easing.TweenUtil;
   
   public class ClueItemUI extends EventDispatcher
   {
      
      private var m_mcClueMask:MovieClip;
      
      private var m_mcClueFlag:MovieClip;
      
      private var m_mcQues:MovieClip;
      
      private var m_txtClueIndex:TextField;
      
      private var m_clueItemData:ClueItemData;
      
      private var m_clueStatus:int;
      
      private var m_index:int;
      
      private var m_status:int = 0;
      
      public function ClueItemUI(param1:MovieClip, param2:MovieClip, param3:int)
      {
         super();
         m_index = param3;
         this.m_mcClueMask = param1;
         m_mcClueMask.addEventListener("click",onClueClick);
         m_mcClueMask.buttonMode = true;
         this.m_mcClueFlag = param2;
         this.m_mcClueFlag.mouseChildren = false;
         this.m_mcClueFlag.mouseEnabled = false;
         m_mcQues = m_mcClueFlag["fla_mcQues"];
         m_txtClueIndex = m_mcClueFlag["fla_txtClueIndex"];
         clueItemData = new ClueItemData(param3 + 1);
      }
      
      public function get index() : int
      {
         return m_index;
      }
      
      public function get status() : int
      {
         return m_status;
      }
      
      public function get mcClueMask() : MovieClip
      {
         return m_mcClueMask;
      }
      
      override public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         super.addEventListener(param1,param2,param3,param4,param5);
      }
      
      protected function onClueClick(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
      }
      
      public function get clueItemData() : ClueItemData
      {
         return m_clueItemData;
      }
      
      public function set status(param1:int) : void
      {
         m_status = param1;
      }
      
      public function set clueItemData(param1:ClueItemData) : void
      {
         m_clueItemData = param1;
         m_txtClueIndex.text = "线索" + m_clueItemData.clueId;
      }
      
      public function updateWhenOpenPanel() : void
      {
         if(m_status == 2 && m_mcClueMask.alpha != 0)
         {
            TweenUtil.tweenTo(m_mcClueMask,0.5,{"alpha":0});
         }
         else if(m_status == 1 || m_status == 0)
         {
            m_mcClueMask.alpha = 1;
         }
         switch(this.m_status)
         {
            case 0:
               m_txtClueIndex.visible = false;
               m_mcQues.visible = true;
               m_mcClueFlag.visible = true;
               break;
            case 1:
               m_txtClueIndex.visible = true;
               m_mcQues.visible = false;
               m_mcClueFlag.visible = true;
               break;
            case 2:
               m_txtClueIndex.visible = false;
               m_mcClueFlag.visible = false;
         }
      }
   }
}

