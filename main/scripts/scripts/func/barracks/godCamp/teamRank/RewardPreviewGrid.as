package func.barracks.godCamp.teamRank
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import newFunc.auction.AuctionControl;
   import newFunc.auction.AuctionGoodsXmlData;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class RewardPreviewGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_txtCount:F_label;
      
      private var m_mcFinish:MovieClip;
      
      private var m_index:int;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_xmlObj:Object;
      
      public function RewardPreviewGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc2_:F_absGrid = null;
         var _loc1_:int = 0;
         m_txtCount = new F_label(m_content["fla_txtValue"]);
         m_mcFinish = m_content["fla_mcFinish"];
         m_mcFinish.visible = false;
         m_gridVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            _loc2_ = new F_absGrid(_loc1_,m_content["fla_mcItem" + _loc1_]);
            m_gridVec.push(_loc2_);
            _loc1_++;
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Array = null;
         var _loc5_:Array = null;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:Boolean = false;
         var _loc11_:F_absGrid = null;
         var _loc10_:Array = null;
         var _loc7_:int = 0;
         var _loc3_:AuctionGoodsXmlData = null;
         var _loc4_:PropBaseData = null;
         m_xmlObj = param1;
         if(param1)
         {
            _loc2_ = StringUtil.extractStringToIntArray(param1["ScoreRange"]);
            _loc5_ = StringUtil.extractStringToNumberInArray(param1["GoodsRatio"]);
            _loc9_ = int(_loc2_[0]);
            _loc6_ = CampRankControl.getInstance().campValue;
            _loc8_ = CampRankControl.getInstance().passId == int(param1["PassId"]);
            this.m_mcFinish.visible = _loc6_ >= _loc9_ && _loc6_ <= _loc2_[1] && _loc8_;
            m_txtCount.text = _loc9_ + "~" + _loc2_[1];
            _loc7_ = 0;
            while(_loc7_ < 10)
            {
               _loc11_ = m_gridVec[_loc7_];
               _loc10_ = _loc5_[_loc7_];
               if(_loc10_)
               {
                  _loc3_ = AuctionControl.getInstance().auctionGoodsDic.getValue(_loc10_[0]);
                  _loc4_ = GameData.g_propList.getProp(_loc3_.itemId);
                  if(_loc4_.ItemKind2 == 188)
                  {
                     if(_loc3_.quality > 6)
                     {
                        if(_loc3_.quality == 20)
                        {
                           _loc4_.quality = 6;
                           _loc4_.beastAbility = _loc3_.quality;
                        }
                     }
                  }
                  else if(_loc4_.ItemKind2 == 211)
                  {
                     _loc4_.quality = _loc3_.quality;
                  }
                  _loc11_.addOrUpdateIcon(_loc4_);
                  _loc11_.visible = true;
               }
               else
               {
                  _loc11_.addOrUpdateIcon(null);
                  _loc11_.visible = false;
               }
               _loc7_++;
            }
            this.m_content.visible = true;
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

