package newFunc.scorpion
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.SoulAvatarData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.driveYearBeast.DriveYearBeastSend;
   import func.handBook.chooseSoul.ChooseSoulPanel;
   import uiComponent.F_displayPlugin;
   
   public class SoulPutOnItem extends F_displayPlugin
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcHead:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_btnCancle:SimpleButton;
      
      private var m_soulId:int = 0;
      
      private var m_soulData:SoulAvatarData;
      
      private var m_currentSoulId:int;
      
      public function SoulPutOnItem(param1:MovieClip, param2:int)
      {
         super(param1);
         m_content = param1;
         m_index = param2;
         initUI();
         RegisterEvent();
      }
      
      private function initUI() : void
      {
         m_soulAvatar = new ResetBitmap();
         m_mcHead = m_content["fla_mcAvatar"];
         this.m_mcHead.addChild(this.m_soulAvatar);
         m_btnCancle = m_content["fla_btnCancle"];
         m_soulAvatar.x = 19;
         m_soulAvatar.y = 19;
      }
      
      private function RegisterEvent() : void
      {
         m_mcHead.addEventListener("click",OnBtnAddClicked);
         m_btnCancle.addEventListener("click",OnBtnCancleClicked);
      }
      
      private function OnBtnAddClicked(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc5_:Array = GameData.g_goodsList.getAllSoulItems(false);
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < _loc5_.length)
         {
            _loc4_ = _loc5_[_loc3_];
            if(!_loc4_.stagePayOver && !_loc4_.veteranOver)
            {
               _loc2_.push(_loc5_[_loc3_]);
            }
            _loc3_++;
         }
         ChooseSoulPanel.getInstance().resetData(_loc2_,"");
         openChooseSoulPanel();
      }
      
      private function openChooseSoulPanel() : void
      {
         ChooseSoulPanel.getInstance().x = 250;
         ChooseSoulPanel.getInstance().y = 30;
         ChooseSoulPanel.getInstance().openChooseSoulPanel(selectSoul);
      }
      
      private function OnBtnCancleClicked(param1:MouseEvent) : void
      {
         DriveYearBeastSend.requestCancle(m_soulId,m_index + 1);
         this.clearAvatar();
      }
      
      private function selectSoul(param1:PropBaseData) : void
      {
         soulId = param1.itemId;
         DriveYearBeastSend.requestSpeed(soulId,m_index + 1);
         ChooseSoulPanel.getInstance().hide();
      }
      
      public function isShowCancleBtn(param1:Boolean) : void
      {
         m_btnCancle.visible = param1;
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = scorpionControl.getInstance().soulSearchList;
         if(_loc1_ == null)
         {
            m_btnCancle.visible = false;
         }
         else
         {
            m_btnCancle.visible = true;
            _loc2_ = 1;
            while(_loc2_ <= _loc1_.length)
            {
               if(m_index + 1 == _loc2_)
               {
                  m_currentSoulId = _loc1_[_loc2_];
                  soulId = m_currentSoulId;
               }
               _loc2_++;
            }
         }
      }
      
      public function get soulId() : int
      {
         return m_soulId;
      }
      
      public function set soulId(param1:int) : void
      {
         m_soulId = param1;
         if(m_soulId == 0 || m_soulId < 0)
         {
            m_soulAvatar.bitmapData = null;
         }
         else
         {
            m_soulAvatar.getBitmapDataByStr(DataSoulAvatarControl.getInstance().getBattleAvatar(m_soulId));
         }
      }
      
      public function clearAvatar() : void
      {
         soulId = 0;
      }
   }
}

