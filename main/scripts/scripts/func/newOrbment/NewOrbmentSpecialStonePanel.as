package func.newOrbment
{
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.orbment.OrbmentModule;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class NewOrbmentSpecialStonePanel extends CommonWindow
   {
      
      private static const ITEM_NUM:int = 10;
      
      private var m_specialStoneitemVec:Array;
      
      private var m_soulStone:Array;
      
      private var m_maxPage:int;
      
      private var m_curPage:int;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_textPage:F_label;
      
      public function NewOrbmentSpecialStonePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc4_:int = 0;
         var _loc6_:Array = null;
         var _loc5_:MovieClip = null;
         var _loc1_:F_label = null;
         var _loc2_:F_label = null;
         var _loc3_:F_absGrid = null;
         super.abs_initChildrenName();
         m_specialStoneitemVec = [];
         _loc4_ = 0;
         while(_loc4_ < 10)
         {
            _loc6_ = [];
            _loc5_ = m_mainView["fla_specialStoneitem" + _loc4_];
            _loc1_ = new F_label(m_mainView["fla_specialStoneitem" + _loc4_]["fla_txtSoulName"]);
            _loc2_ = new F_label(m_mainView["fla_specialStoneitem" + _loc4_]["fla_txtStoneName"]);
            _loc3_ = new F_absGrid(0,m_mainView["fla_specialStoneitem" + _loc4_]["fla_mcIcon"]);
            _loc6_.push(_loc5_,_loc1_,_loc2_,_loc3_);
            m_specialStoneitemVec.push(_loc6_);
            _loc4_++;
         }
         m_btnPageUp = m_mainView["fla_mcPage"]["fla_btnPageUp"] as SimpleButton;
         m_btnPageDown = m_mainView["fla_mcPage"]["fla_btnPageDown"] as SimpleButton;
         m_textPage = new F_label(m_mainView["fla_mcPage"]["fla_textPage"] as TextField);
         m_curPage = 1;
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            update();
         }
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            update();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "OrbmentPanel";
         mainViewClass = "Fla_Stone_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update();
      }
      
      override protected function updateWhenHide() : void
      {
         m_curPage = 1;
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc9_:PropBaseData = null;
         var _loc6_:int = 0;
         var _loc14_:Array = null;
         var _loc10_:Array = null;
         var _loc7_:int = 0;
         _loc9_ = null;
         var _loc12_:String = null;
         var _loc8_:int = 0;
         _loc5_ = 0;
         var _loc13_:int = 0;
         var _loc2_:PropBaseData = null;
         if(!m_mainView)
         {
            return;
         }
         _loc10_ = GameData.g_goodsList.getAllSoulItems();
         m_soulStone = [];
         var _loc11_:String = "";
         var _loc4_:String = "";
         _loc5_ = 0;
         while(_loc5_ < _loc10_.length)
         {
            _loc9_ = _loc10_[_loc5_];
            if(_loc9_.orbmentSlotList)
            {
               _loc6_ = 1;
               while(_loc6_ < _loc9_.orbmentSlotList.length)
               {
                  _loc14_ = [];
                  if(_loc9_.orbmentSlotList[_loc6_].item >= 8001 && _loc9_.orbmentSlotList[_loc6_].item <= 10001)
                  {
                     _loc14_.push(_loc9_.name,_loc9_.orbmentSlotList[_loc6_].item);
                     _loc11_ += _loc9_.name + "," + _loc9_.orbmentSlotList[_loc6_].item + ",等级：" + _loc9_.orbmentSlotList[_loc6_].level + "|";
                     m_soulStone.push(_loc14_);
                  }
                  _loc6_++;
               }
            }
            _loc5_++;
         }
         _loc10_ = GameData.g_goodsList.getAllItems();
         _loc7_ = 0;
         while(_loc7_ < _loc10_.length)
         {
            _loc9_ = _loc10_[_loc7_];
            if(_loc9_.id >= 8001 && _loc9_.id <= 10001)
            {
               _loc4_ += _loc9_.id + "|";
            }
            _loc7_++;
         }
         var _loc3_:String = [];
         for(_loc12_ in GameData.g_orbmentList)
         {
            if(int(_loc12_) >= 8001 && int(_loc12_) <= 10001)
            {
               _loc8_ = OrbmentModule.getInstance().getItemNum(int(_loc12_));
               _loc3_ += int(_loc12_) + "," + _loc8_ + "|";
            }
         }
         var _loc1_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "Stone":_loc11_,
            "bagStone":_loc4_,
            "orbmentBagStone":_loc3_
         });
         ReportLogUtils.send(_loc1_,"receiveNewOrbmentSpecialStone");
         if(m_soulStone)
         {
            m_maxPage = (m_soulStone.length + 10 - 1) / 10;
            if(m_maxPage <= 0)
            {
               m_maxPage = 1;
            }
            if(m_curPage > m_maxPage)
            {
               m_curPage = m_maxPage;
            }
            m_textPage.text = m_curPage + "/" + m_maxPage;
            _loc5_ = 0;
            while(_loc5_ < 10)
            {
               if(m_soulStone[(m_curPage - 1) * 10 + _loc5_])
               {
                  m_specialStoneitemVec[_loc5_][0].visible = true;
                  m_specialStoneitemVec[_loc5_][1].text = m_soulStone[(m_curPage - 1) * 10 + _loc5_][0];
                  _loc13_ = int(m_soulStone[(m_curPage - 1) * 10 + _loc5_][1]);
                  _loc2_ = GameData.g_propList.getProp(_loc13_);
                  m_specialStoneitemVec[_loc5_][2].text = _loc2_.name;
                  m_specialStoneitemVec[_loc5_][3].addOrUpdateIconByPropId(_loc13_);
               }
               else
               {
                  m_specialStoneitemVec[_loc5_][0].visible = false;
               }
               _loc5_++;
            }
         }
      }
   }
}

