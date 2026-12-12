package func.handBook.ui.soulInfo
{
   import control.data.DataSoulPalace;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.handBook.HandBookModule;
   import func.handBook.ui.soulCollect.HandBookCollectData;
   import module.ModuleManager;
   import module.StaticModule;
   import uiComponent.text.F_label;
   
   public class HandBookSoulInfoTasklist
   {
      
      private var m_content:MovieClip;
      
      private var m_data:HandBookCollectData;
      
      private var m_textGetMethod:F_label;
      
      private var m_textDescribe:F_label;
      
      private var m_btnViewSecret:SimpleButton;
      
      private var m_btnGoCatchSoul:SimpleButton;
      
      private var m_taskVec:Vector.<HandBookOneTaskItem>;
      
      public function HandBookSoulInfoTasklist(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_textGetMethod = new F_label(m_content["fla_textGetMethod"] as TextField);
         m_textDescribe = new F_label(m_content["fla_textDescribe"] as TextField);
         m_btnGoCatchSoul = m_content["fla_btnGOCatchSoul"] as SimpleButton;
         m_btnGoCatchSoul.addEventListener("click",onGoCatchSoul);
         m_btnViewSecret = m_content["fla_btnViewSecret"] as SimpleButton;
         m_btnViewSecret.addEventListener("click",onViewSecret);
         m_taskVec = new Vector.<HandBookOneTaskItem>();
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_taskVec.push(new HandBookOneTaskItem(m_content["fla_task" + _loc1_] as MovieClip,_loc1_));
            _loc1_++;
         }
      }
      
      private function onGoCatchSoul(param1:MouseEvent) : void
      {
         HandBookModule.getInstance().closePanel();
         DataSoulPalace.getInstance().openCatchSoul(m_data.itemId);
         ModuleManager.getInstance().openPanel(StaticModule.name_SoulPalace);
      }
      
      private function onViewSecret(param1:MouseEvent) : void
      {
         HandBookModule.getInstance().changeSecretVisible(true);
      }
      
      public function refresh(param1:HandBookCollectData) : void
      {
         var _loc2_:int = 0;
         m_data = param1;
         if(param1.soulStockOut == 0)
         {
            m_textGetMethod.text = "已绝版";
            m_btnGoCatchSoul.visible = false;
         }
         else
         {
            m_textGetMethod.text = "获得方式：猎魂殿";
            m_btnGoCatchSoul.visible = true;
         }
         m_textDescribe.text = "完成2个任务开启" + param1.ball.name + "秘笈哦~";
         m_btnViewSecret.visible = param1.completeCount > 1;
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            m_taskVec[_loc2_].soulId = param1.itemId;
            m_taskVec[_loc2_].status = param1.getSoulTaskByIndex(_loc2_ + 1);
            _loc2_++;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
   }
}

