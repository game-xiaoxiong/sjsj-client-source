package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="500",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class Auction_Res extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function Auction_Res()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Auction_Main_Panel"] = getDefinitionByName("Auction_Main_Panel") as Class;
         this.resourceDic["SJ_AuctionGoods_Render"] = getDefinitionByName("SJ_AuctionGoods_Render") as Class;
         this.resourceDic["SJ_ShareAcitvity_Render"] = getDefinitionByName("SJ_ShareAcitvity_Render") as Class;
         this.resourceDic["SJ_MyAuction_Record_Mc"] = getDefinitionByName("SJ_MyAuction_Record_Mc") as Class;
         this.resourceDic["SJ_Auction_Record_Mc"] = getDefinitionByName("SJ_Auction_Record_Mc") as Class;
         this.resourceDic["SJ_Auction_Price_Alert_Mc"] = getDefinitionByName("SJ_Auction_Price_Alert_Mc") as Class;
      }
   }
}

