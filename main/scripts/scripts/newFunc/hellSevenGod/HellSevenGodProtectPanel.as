package newFunc.hellSevenGod
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.SoulAvatarData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class HellSevenGodProtectPanel extends CommonWindow
   {
      
      private var m_bitmapAvatar:ResetBitmap;
      
      private var m_btnGive:F_button;
      
      private var m_btnOther:F_button;
      
      private var m_grid:F_absGrid;
      
      private var m_index:int;
      
      private var m_textContent:F_label;
      
      private var m_textNum:F_label;
      
      private var m_textTitle:F_label;
      
      public function HellSevenGodProtectPanel()
      {
         super();
      }
      
      public function update(param1:int) : void
      {
         var _loc8_:int = 0;
         var _loc3_:SoulAvatarData = null;
         var _loc9_:PropBaseData = null;
         var _loc5_:String = null;
         var _loc6_:Array = null;
         var _loc4_:Array = null;
         var _loc7_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc2_:Object = HellSeventGodControl.getInstance().oneProtectData(param1);
         if(_loc2_)
         {
            m_index = param1;
            _loc8_ = int(_loc2_["SoulId"]);
            _loc3_ = DataSoulAvatarControl.getInstance().getSoulAvata(_loc8_);
            if(m_index == 7)
            {
               m_bitmapAvatar.getBitmapDataByStr("avatar_touxiang_bsx_zhurong_1007501");
               m_bitmapAvatar.scaleX = -1;
               m_bitmapAvatar.x = -_loc3_.gaineX + 50;
            }
            else
            {
               m_bitmapAvatar.getBitmapDataByStr(_loc3_.gaineName);
               m_bitmapAvatar.scaleX = -1;
               if(m_index == 1)
               {
                  m_bitmapAvatar.x = -_loc3_.gaineX - 100;
               }
               else if(m_index == 4)
               {
                  m_bitmapAvatar.x = -_loc3_.gaineX - 50;
               }
               else
               {
                  m_bitmapAvatar.x = -_loc3_.gaineX;
               }
               m_bitmapAvatar.y = _loc3_.gaineY;
            }
            _loc9_ = GameData.g_propList.getProp(_loc8_);
            _loc5_ = StringUtil.remove(_loc9_.name.toString(),"武魂");
            _loc6_ = StringUtil.extractStringToArray(_loc2_["CostList"],",");
            _loc4_ = StringUtil.extractStringToArray(_loc2_["RewardList"],",");
            m_textTitle.text = _loc5_ + "守护神";
            m_textContent.text = "想要封印之灵？先给我" + _loc6_[1] + "个守护信物。\n（" + _loc5_ + "守护神拥有" + _loc4_[1] + "封印之灵）";
            m_grid.addOrUpdateIconByPropId(int(_loc6_[0]));
            m_textNum.text = HellSeventGodControl.getInstance().propNum + "/" + _loc6_[1];
            _loc7_ = HellSeventGodControl.getInstance().cheakOpenProtecter(param1 - 1);
            if(m_index == 8)
            {
               m_textTitle.text = "冥界之主董卓";
               m_textContent.text = "守护信物在冥域火焰的锻炼重铸后也可以获得封印之灵。(每次用5个守护信物锻炼可获得10个封印之灵)";
               m_btnGive.visible = false;
               m_btnOther.visible = true;
               m_btnOther.addEventListener("click",onOtherClick);
               m_bitmapAvatar.x = -_loc3_.gaineX + 50;
               m_bitmapAvatar.y = _loc3_.gaineY;
            }
            else
            {
               m_btnOther.visible = false;
               if(_loc7_ == 2)
               {
                  m_textContent.text = "已上交信物，" + _loc5_ + "已将封印之灵给你";
                  m_btnGive.visible = false;
               }
               else if(_loc7_ == 1)
               {
                  m_btnGive.visible = true;
               }
               else
               {
                  m_btnGive.visible = false;
               }
            }
         }
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_bitmapAvatar = new ResetBitmap();
         (m_mainView["fla_mcHolder"] as MovieClip).addChild(m_bitmapAvatar);
         m_textTitle = new F_label(m_mainView["fla_textTitle"]);
         m_textContent = new F_label(m_mainView["fla_textContent"]);
         m_grid = new F_absGrid(0,m_mainView["fla_grid"]);
         m_textNum = new F_label(m_mainView["fla_textNum"]);
         m_btnGive = new F_button(m_mainView["fla_BtnGive"]);
         m_btnGive.addEventListener("click",onGive);
         m_btnOther = new F_button(m_mainView["fla_btnOther"]);
         m_btnOther.visible = false;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         hasMask = true;
         resourceName = "HellSevenGod";
         mainViewClass = "HellSevenGod_Protect_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update(HellSeventGodControl.getInstance().m_curProtect);
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update(HellSeventGodControl.getInstance().m_curProtect);
      }
      
      private function onGive(param1:MouseEvent) : void
      {
         if(HellSeventGodControl.getInstance().cheakOpenProtecter(m_index - 1) == 1)
         {
            HellSevenGodSend.requestProtectReward(m_index);
         }
      }
      
      private function onOtherClick(param1:MouseEvent) : void
      {
         HellSevenGodSend.requestProtectReward(m_index);
      }
   }
}

