package func.barracks.godCamp.ui
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.barracks.data.GodCampConfigData;
   import func.barracks.data.GodCampConfigDataItem;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.godCamp.godcampBless.GodCampBlessConfigData;
   import func.barracks.godCamp.godcampBless.GodCampBlessConfigDataItem;
   import func.barracks.godCamp.godcampBless.GodCampBlessDataControl;
   import net.protocol.kingdom.KingdomSend;
   import utils.StringUtil;
   
   public class GodCampLevelUp extends GodCampBasePanel
   {
      
      private var m_txtMemberChange:TextField;
      
      private var m_btnLevelUp:GodCampFuncBtn;
      
      private var m_txtResArr:Array = [];
      
      public function GodCampLevelUp(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtMemberChange = m_mainView["fla_txtMemberMax"];
         m_txtResArr[34] = m_mainView["fla_txtFood"];
         m_txtResArr[33] = m_mainView["fla_txtStone"];
         m_txtResArr[36] = m_mainView["fla_txtGodStone"];
         m_btnLevelUp = new GodCampFuncBtn(m_mainView["fla_btnLevelUp"],1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GodCamp";
         mainViewClass = "GodCamp_Levelup_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc1_:GodCampConfigDataItem = null;
         var _loc12_:GodCampConfigDataItem = null;
         var _loc10_:GodCampBlessConfigDataItem = null;
         var _loc2_:GodCampBlessConfigDataItem = null;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         super.updateWhenShow();
         for each(var _loc11_:TextField in m_txtResArr)
         {
            _loc11_.textColor = 16777215;
            _loc11_.text = "--";
         }
         var _loc5_:int = GodCampControl.getInstance().levelUpType;
         m_btnLevelUp.updateParamArr(_loc5_);
         var _loc9_:GodCampBlessDataControl = GodCampBlessDataControl.getInstance();
         switch(_loc5_)
         {
            case 0:
               _loc4_ = m_funcData.level;
               _loc6_ = _loc4_ + 1 > 25 ? 25 : _loc4_ + 1;
               _loc1_ = GodCampConfigData.getInstance().getPosCountByLevel(_loc4_);
               _loc12_ = GodCampConfigData.getInstance().getPosCountByLevel(_loc6_);
               m_txtMemberChange.text = StringUtil.format("成员:{0}——>{1}",_loc1_.total,_loc12_.total);
               _loc7_ = GodCampControl.getInstance().getLevelUpCostArr(_loc5_);
               break;
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
               _loc4_ = int(_loc9_.blessLevelArr[_loc5_]);
               _loc6_ = _loc4_ + 1 > 10 ? 10 : _loc4_ + 1;
               _loc7_ = GodCampControl.getInstance().getLevelUpCostArr(_loc5_);
               _loc10_ = GodCampBlessConfigData.getInstance().getItem(_loc5_,_loc4_);
               _loc2_ = GodCampBlessConfigData.getInstance().getItem(_loc5_,_loc6_);
               m_txtMemberChange.text = StringUtil.format("当前等级：{0}\n下一等级：{1}",_loc10_ ? _loc10_.effectDesc : "无祝福效果",_loc2_.effectDesc);
         }
         _loc8_ = 0;
         while(_loc8_ < _loc7_.length)
         {
            _loc3_ = int(_loc7_[_loc8_]["resId"]);
            (m_txtResArr[_loc3_] as TextField).text = _loc7_[_loc8_]["resNum"] + "/" + m_funcData.getRes(_loc3_);
            if(_loc7_[_loc8_]["resNum"] <= m_funcData.getRes(_loc3_))
            {
               (m_txtResArr[_loc3_] as TextField).textColor = 16777215;
            }
            else
            {
               (m_txtResArr[_loc3_] as TextField).textColor = 16711680;
            }
            _loc8_++;
         }
         KingdomSend.requestAllData(m_funcData.generalMemberData.playerData.id);
      }
   }
}

