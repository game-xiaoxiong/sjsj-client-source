package func.newOrbment
{
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.utils.getTimer;
   import func.mallActivity.orbmentQuickBuy.MallOrbmentControl;
   import func.newOrbment.inlay.NewOrbmentInlayLine;
   import func.newOrbment.inlay.NewOrbmentInlaySlot;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   
   public class NewOrbmentInlay
   {
      
      private static const LINE_COUNT:int = 3;
      
      private var m_content:MovieClip;
      
      private var m_lineVec:Vector.<NewOrbmentInlayLine>;
      
      private var m_btnSave:F_button;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_btnOneKeyOut:SimpleButton;
      
      private var m_saveTime:int = 0;
      
      public function NewOrbmentInlay(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc2_:int = 0;
         m_lineVec = new Vector.<NewOrbmentInlayLine>();
         var _loc1_:NewOrbmentInlaySlot = new NewOrbmentInlaySlot(m_content["fla_mcSlot1"] as MovieClip,1,1);
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_lineVec.push(new NewOrbmentInlayLine(m_content["fla_mcLine" + (_loc2_ + 1)],_loc2_ + 1,_loc1_));
            _loc2_++;
         }
         m_btnSave = new F_button(m_content["fla_btnSave"] as SimpleButton);
         m_btnBuy = m_content["fla_btnBuyOrbment"] as SimpleButton;
         m_btnOneKeyOut = m_content["fla_btnOneKeyOut"] as SimpleButton;
      }
      
      public function refresh(param1:int = 0) : void
      {
         for each(var _loc2_:NewOrbmentInlayLine in this.m_lineVec)
         {
            _loc2_.refresh(param1);
         }
         if(NewOrbmentControl.getInstance().checkShouldSave())
         {
            m_btnSave.enabled = true;
         }
         else
         {
            m_btnSave.enabled = false;
         }
      }
      
      private function onSave(param1:MouseEvent) : void
      {
         var _loc2_:int = getTimer();
         if(_loc2_ - m_saveTime <= 3000)
         {
            PromptControl.getInstance().autoDestroyText("正在冷却中");
         }
         else
         {
            NewOrbmentControl.getInstance().requestSave();
            m_saveTime = _loc2_;
         }
      }
      
      private function onOneKeyOut(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:Object = null;
         var _loc6_:PropBaseData = null;
         var _loc5_:SoulSlotData = SoulModel.getInstance().getSoul(NewOrbmentControl.getInstance().panelData.slotId);
         var _loc9_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc5_.ball.itemId);
         var _loc2_:Boolean = true;
         if(_loc9_)
         {
            _loc3_ = 1;
            while(_loc3_ < 8)
            {
               _loc4_ = int(_loc9_.getRealSlotId(_loc3_));
               _loc7_ = _loc5_.ball.orbmentSlotList;
               if(_loc7_)
               {
                  _loc8_ = _loc7_[_loc4_ % 10];
                  if(_loc8_)
                  {
                     _loc6_ = GameData.g_propList.getProp(_loc8_.item);
                     if(_loc6_)
                     {
                        NewOrbmentControl.getInstance().selectOrbmentSlot(_loc4_);
                        NewOrbmentControl.getInstance().inlayItem(0);
                        _loc2_ = false;
                     }
                  }
               }
               _loc3_++;
            }
         }
         if(_loc2_)
         {
            PromptControl.getInstance().autoDestroyText("当前没有镶嵌星魂");
         }
      }
      
      private function onBuyOrbment(param1:MouseEvent) : void
      {
         MallOrbmentControl.getInstance().openPanel();
      }
      
      public function addAllEventListener() : void
      {
         m_btnSave.addEventListener("click",onSave);
         m_btnBuy.addEventListener("click",onBuyOrbment);
         m_btnOneKeyOut.addEventListener("click",onOneKeyOut);
      }
      
      public function removeAllEventListener() : void
      {
         m_btnSave.removeEventListener("click",onSave);
         m_btnBuy.removeEventListener("click",onBuyOrbment);
         m_btnOneKeyOut.removeEventListener("click",onOneKeyOut);
      }
   }
}

