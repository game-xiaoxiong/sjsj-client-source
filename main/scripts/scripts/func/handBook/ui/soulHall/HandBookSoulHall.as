package func.handBook.ui.soulHall
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.handBook.ui.soulCollect.HandBookCollectControl;
   import func.handBook.ui.soulCollect.HandBookCollectData;
   import ui.prompt.PromptControl;
   
   public class HandBookSoulHall
   {
      
      private static const DEFAULT_MODE:int = 0;
      
      private static const SET_MODE:int = 1;
      
      private static const LEVEL_COUNT_ARR:Array = [4,8,12];
      
      private static const POSITION_ARR:Array = [[[25,49,206,4]],[[5,19,103,8]],[[5,19,103,8]],[[5,49,68,12]]];
      
      private var m_content:MovieClip;
      
      private var m_btnSet:SimpleButton;
      
      private var m_btnSave:SimpleButton;
      
      private var m_soulItemVec:Vector.<HandBookSoulItem>;
      
      private var m_mode:int;
      
      public function HandBookSoulHall(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_btnSet = m_content["fla_btnSet"] as SimpleButton;
         m_btnSet.addEventListener("click",onSet);
         m_btnSave = m_content["fla_btnSave"] as SimpleButton;
         m_btnSave.addEventListener("click",onSave);
         m_soulItemVec = new Vector.<HandBookSoulItem>();
         this.resetSoulItem();
         changeDefaultMode();
      }
      
      private function onSet(param1:MouseEvent) : void
      {
         changeSetMode();
      }
      
      private function onSave(param1:MouseEvent) : void
      {
         HandBookHallControl.getInstance().saveDisplayList();
         changeDefaultMode();
      }
      
      private function changeSetMode() : void
      {
         m_mode = 1;
         m_btnSet.visible = false;
         m_btnSave.visible = true;
         for each(var _loc1_:HandBookSoulItem in m_soulItemVec)
         {
            _loc1_.displayBtnVisible = true;
         }
      }
      
      public function changeDefaultMode() : void
      {
         m_mode = 0;
         m_btnSet.visible = true;
         m_btnSave.visible = false;
         for each(var _loc1_:HandBookSoulItem in m_soulItemVec)
         {
            _loc1_.displayBtnVisible = false;
         }
      }
      
      private function resetSoulItem() : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc6_:int = 0;
         var _loc11_:HandBookSoulItem = null;
         var _loc4_:int = 0;
         var _loc1_:int = int(LEVEL_COUNT_ARR[_loc4_]);
         var _loc8_:int = -1;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc1_)
         {
            if(m_soulItemVec.length <= _loc6_)
            {
               _loc11_ = new HandBookSoulItem(_loc6_ + 1);
               m_soulItemVec.push(_loc11_);
               this.m_content.addChild(_loc11_.content);
            }
            if(_loc3_ >= _loc7_)
            {
               _loc8_++;
               _loc3_ = 1;
               _loc2_ = POSITION_ARR[_loc4_][_loc8_];
               _loc7_ = int(_loc2_[3]);
               _loc5_ = int(_loc2_[0]);
               _loc9_ = int(_loc2_[1]);
               _loc10_ = int(_loc2_[2]);
            }
            else
            {
               _loc5_ += _loc10_;
               _loc2_ = POSITION_ARR[_loc6_][_loc4_];
               _loc9_ = int(_loc2_[1]);
               _loc3_++;
            }
            m_soulItemVec[_loc6_].resetPosition(_loc5_,_loc9_);
            _loc6_++;
         }
         while(this.m_soulItemVec.length > _loc1_)
         {
            _loc11_ = this.m_soulItemVec.pop();
            if(_loc11_)
            {
               this.m_content.removeChild(_loc11_.content);
            }
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function refresh(param1:int) : void
      {
         switch(param1)
         {
            case 0:
               refreshMine();
               break;
            case 1:
               refreshOther();
         }
      }
      
      private function refreshMine() : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc1_:HandBookCollectData = null;
         var _loc5_:PropBaseData = null;
         m_btnSet.visible = true;
         var _loc4_:int = int(m_soulItemVec.length);
         if(m_mode == 0)
         {
            _loc2_ = HandBookHallControl.getInstance().DisplayList;
         }
         else
         {
            _loc2_ = HandBookHallControl.getInstance().getTempShowList();
         }
         _loc3_ = 1;
         while(_loc3_ <= _loc4_)
         {
            _loc1_ = HandBookCollectControl.getInstance().getDataBySoulId(_loc2_[_loc3_]);
            if(_loc1_)
            {
               if(_loc1_.specId == null)
               {
                  PromptControl.getInstance().autoDestroyText("选中武魂在武魂录中不存在");
                  m_soulItemVec[_loc3_ - 1].soulData = null;
               }
               else
               {
                  _loc5_ = GameData.g_goodsList.getItem(_loc1_.specId);
                  if(_loc5_)
                  {
                     m_soulItemVec[_loc3_ - 1].soulData = _loc5_;
                  }
                  else
                  {
                     PromptControl.getInstance().autoDestroyText("选中的武魂可能被丢弃了");
                     m_soulItemVec[_loc3_ - 1].soulData = null;
                     HandBookHallControl.getInstance().resetOneSlot(_loc3_);
                  }
               }
            }
            else
            {
               m_soulItemVec[_loc3_ - 1].soulData = null;
            }
            _loc3_++;
         }
      }
      
      private function refreshOther() : void
      {
         var _loc1_:int = 0;
         m_btnSet.visible = false;
         var _loc2_:int = int(m_soulItemVec.length);
         _loc1_ = 1;
         while(_loc1_ <= _loc2_)
         {
            m_soulItemVec[_loc1_ - 1].soulData = HandBookHallControl.getInstance().getOtherSoulByIndex(_loc1_);
            _loc1_++;
         }
      }
   }
}

